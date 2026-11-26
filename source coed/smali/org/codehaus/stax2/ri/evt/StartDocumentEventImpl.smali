###### Class org.codehaus.stax2.ri.evt.StartDocumentEventImpl (org.codehaus.stax2.ri.evt.StartDocumentEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/StartDocument;


# instance fields
.field private final mEncodingScheme:Ljava/lang/String;

.field private final mEncodingSet:Z

.field private final mIsStandalone:Z

.field private final mStandaloneSet:Z

.field private final mSystemId:Ljava/lang/String;

.field private final mVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 6

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingScheme:Ljava/lang/String;

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingSet:Z

    iput-object p3, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    iput-boolean p4, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mStandaloneSet:Z

    iput-boolean p5, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mIsStandalone:Z

    const-string p1, ""

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mSystemId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/XMLStreamReader;)V
    .registers 5

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    invoke-interface {p2}, Ljavax/xml/stream/XMLStreamReader;->standaloneSet()Z

    move-result v0

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mStandaloneSet:Z

    invoke-interface {p2}, Ljavax/xml/stream/XMLStreamReader;->isStandalone()Z

    move-result v0

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mIsStandalone:Z

    invoke-interface {p2}, Ljavax/xml/stream/XMLStreamReader;->getVersion()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    :cond_1b
    const-string v0, "1.0"

    :cond_1d
    iput-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    invoke-interface {p2}, Ljavax/xml/stream/XMLStreamReader;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingScheme:Ljava/lang/String;

    if-eqz p2, :cond_2f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_2f

    const/4 p2, 0x1

    goto :goto_30

    :cond_2f
    const/4 p2, 0x0

    :goto_30
    iput-boolean p2, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingSet:Z

    if-eqz p1, :cond_39

    invoke-interface {p1}, Ljavax/xml/stream/Location;->getSystemId()Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    :cond_39
    const-string p1, ""

    :goto_3b
    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mSystemId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public encodingSet()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingSet:Z

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    :cond_8
    instance-of v2, p1, Ljavax/xml/stream/events/StartDocument;

    if-nez v2, :cond_d

    return v1

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/StartDocument;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->encodingSet()Z

    move-result v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->encodingSet()Z

    move-result v3

    if-ne v2, v3, :cond_58

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->isStandalone()Z

    move-result v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->isStandalone()Z

    move-result v3

    if-ne v2, v3, :cond_58

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->standaloneSet()Z

    move-result v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->standaloneSet()Z

    move-result v3

    if-ne v2, v3, :cond_58

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->getSystemId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_58

    return v0

    :cond_58
    return v1
.end method

.method public getCharacterEncodingScheme()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingScheme:Ljava/lang/String;

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    const/4 v0, 0x7

    return v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->encodingSet()Z

    move-result v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->isStandalone()Z

    move-result v1

    if-eqz v1, :cond_c

    add-int/lit8 v0, v0, -0x1

    :cond_c
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->standaloneSet()Z

    move-result v1

    if-eqz v1, :cond_14

    xor-int/lit8 v0, v0, 0x1

    :cond_14
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_1d
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingScheme:Ljava/lang/String;

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_26
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mSystemId:Ljava/lang/String;

    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_2f
    return v0
.end method

.method public isStandalone()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mIsStandalone:Z

    return v0
.end method

.method public isStartDocument()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public standaloneSet()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mStandaloneSet:Z

    return v0
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    const-string v0, "<?xml version=\""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_18

    :cond_10
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mVersion:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1d

    :catch_16
    move-exception p1

    goto :goto_4c

    :cond_18
    :goto_18
    const-string v0, "1.0"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1d
    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    iget-boolean v1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingSet:Z

    if-eqz v1, :cond_33

    const-string v1, " encoding=\""

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mEncodingScheme:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    :cond_33
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mStandaloneSet:Z

    if-eqz v0, :cond_46

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;->mIsStandalone:Z

    if-eqz v0, :cond_41

    const-string v0, " standalone=\"yes\""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_46

    :cond_41
    const-string v0, " standalone=\"no\""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_46
    :goto_46
    const-string v0, " ?>"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4b} :catch_16

    return-void

    :goto_4c
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method

.method public writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeStartDocument()V

    return-void
.end method
