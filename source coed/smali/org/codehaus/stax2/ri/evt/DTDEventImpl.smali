###### Class org.codehaus.stax2.ri.evt.DTDEventImpl (org.codehaus.stax2.ri.evt.DTDEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/DTDEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Lorg/codehaus/stax2/evt/DTD2;


# instance fields
.field protected final mDTD:Ljava/lang/Object;

.field protected mFullText:Ljava/lang/String;

.field protected final mInternalSubset:Ljava/lang/String;

.field protected final mPublicId:Ljava/lang/String;

.field protected final mRootName:Ljava/lang/String;

.field protected final mSystemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 10

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p2, v0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    iput-object p3, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    iput-object p4, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    iput-object p5, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    iput-object p6, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mDTD:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public doGetDocumentTypeDeclaration()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    if-nez v0, :cond_1f

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x40

    goto :goto_11

    :cond_f
    const/16 v0, 0x3c

    :goto_11
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1, v0}, Ljava/io/StringWriter;-><init>(I)V

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->writeAsEncodedUnicode(Ljava/io/Writer;)V

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    :cond_1f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    return-object v0
.end method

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
    instance-of v1, p1, Ljavax/xml/stream/events/DTD;

    if-nez v1, :cond_d

    return v0

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/DTD;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->getDocumentTypeDeclaration()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/DTD;->getDocumentTypeDeclaration()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getDocumentTypeDeclaration()Ljava/lang/String;
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->doGetDocumentTypeDeclaration()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Internal error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getEntities()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/EntityDeclaration;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    const/16 v0, 0xb

    return v0
.end method

.method public getInternalSubset()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    return-object v0
.end method

.method public getNotations()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getProcessedDTD()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mDTD:Ljava/lang/Object;

    return-object v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getRootName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_13
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_1c
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_25
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mDTD:Ljava/lang/Object;

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_2e
    if-nez v0, :cond_39

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    if-eqz v1, :cond_39

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_39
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
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mFullText:Ljava/lang/String;

    if-eqz v0, :cond_a

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :catch_8
    move-exception p1

    goto :goto_60

    :cond_a
    const-string v0, "<!DOCTYPE"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    if-eqz v0, :cond_1d

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_1d
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    const/16 v1, 0x22

    if-eqz v0, :cond_35

    const-string v0, " PUBLIC \""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_3a

    :cond_35
    const-string v0, " SYSTEM"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_3a
    const-string v0, " \""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    :cond_47
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    if-eqz v0, :cond_5a

    const-string v0, " ["

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    :cond_5a
    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5f} :catch_8

    return-void

    :goto_60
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

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mRootName:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mSystemId:Ljava/lang/String;

    iget-object v2, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mPublicId:Ljava/lang/String;

    iget-object v3, p0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->mInternalSubset:Ljava/lang/String;

    invoke-interface {p1, v0, v1, v2, v3}, Lorg/codehaus/stax2/XMLStreamWriter2;->writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;->doGetDocumentTypeDeclaration()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeDTD(Ljava/lang/String;)V

    return-void
.end method
