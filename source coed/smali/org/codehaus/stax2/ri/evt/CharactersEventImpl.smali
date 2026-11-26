###### Class org.codehaus.stax2.ri.evt.CharactersEventImpl (org.codehaus.stax2.ri.evt.CharactersEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/Characters;


# instance fields
.field final mContent:Ljava/lang/String;

.field final mIgnorableWS:Z

.field final mIsCData:Z

.field mIsWhitespace:Z

.field mWhitespaceChecked:Z


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsWhitespace:Z

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    iput-boolean p3, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIgnorableWS:Z

    return-void
.end method

.method private constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;ZZZ)V
    .registers 6

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    iput-boolean p3, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    iput-boolean p4, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsWhitespace:Z

    if-eqz p4, :cond_14

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iput-boolean p5, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIgnorableWS:Z

    return-void

    :cond_14
    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIgnorableWS:Z

    return-void
.end method

.method public static final createIgnorableWS(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;
    .registers 8

    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ZZZ)V

    return-object v0
.end method

.method public static final createNonIgnorableWS(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;
    .registers 8

    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ZZZ)V

    return-object v0
.end method

.method public static writeEscapedXMLText(Ljava/io/Writer;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_59

    move v3, v2

    const/4 v4, 0x0

    :goto_a
    const/16 v5, 0x3e

    const/16 v6, 0x26

    const/16 v7, 0x3c

    if-ge v3, v0, :cond_36

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v7, :cond_36

    if-ne v4, v6, :cond_1b

    goto :goto_36

    :cond_1b
    if-ne v4, v5, :cond_33

    const/4 v8, 0x2

    if-lt v3, v8, :cond_33

    add-int/lit8 v8, v3, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x5d

    if-ne v8, v9, :cond_33

    add-int/lit8 v8, v3, -0x2

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v9, :cond_33

    goto :goto_36

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_36
    :goto_36
    sub-int v8, v3, v2

    if-lez v8, :cond_3d

    invoke-virtual {p0, p1, v2, v8}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    :cond_3d
    if-ge v3, v0, :cond_56

    if-ne v4, v7, :cond_47

    const-string v2, "&lt;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_56

    :cond_47
    if-ne v4, v6, :cond_4f

    const-string v2, "&amp;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_56

    :cond_4f
    if-ne v4, v5, :cond_56

    const-string v2, "&gt;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_56
    :goto_56
    add-int/lit8 v2, v3, 0x1

    goto :goto_6

    :cond_59
    return-void
.end method


# virtual methods
.method public asCharacters()Ljavax/xml/stream/events/Characters;
    .registers 1

    return-object p0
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
    instance-of v2, p1, Ljavax/xml/stream/events/Characters;

    if-nez v2, :cond_d

    return v1

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/Characters;

    iget-object v2, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->isCData()Z

    move-result v2

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isCData()Z

    move-result p1

    if-ne v2, p1, :cond_26

    return v0

    :cond_26
    return v1
.end method

.method public getData()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    return v0

    :cond_7
    const/4 v0, 0x4

    return v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isCData()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    return v0
.end method

.method public isCharacters()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isIgnorableWhiteSpace()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIgnorableWS:Z

    return v0
.end method

.method public isWhiteSpace()Z
    .registers 8

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    if-nez v0, :cond_23

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v2, :cond_1d

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    if-le v5, v6, :cond_1a

    goto :goto_1d

    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_1d
    :goto_1d
    if-ne v4, v2, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsWhitespace:Z

    :cond_23
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsWhitespace:Z

    return v0
.end method

.method public setWhitespaceStatus(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mWhitespaceChecked:Z

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsWhitespace:Z

    return-void
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    if-eqz v0, :cond_16

    const-string v0, "<![CDATA["

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "]]>"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :catch_14
    move-exception p1

    goto :goto_1c

    :cond_16
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->writeEscapedXMLText(Ljava/io/Writer;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_14

    return-void

    :goto_1c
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

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mIsCData:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeCData(Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->mContent:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeCharacters(Ljava/lang/String;)V

    return-void
.end method
