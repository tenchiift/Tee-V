###### Class kh.a (kh.a)
.class public final Lkh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xmlpull/v1/XmlPullParser;


# instance fields
.field public final a:Ljavax/xml/stream/XMLStreamReader;


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljavax/xml/stream/XMLInputFactory;->newInstance()Ljavax/xml/stream/XMLInputFactory;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "javax.xml.stream.supportDTD"

    invoke-virtual {v0, v2, v1}, Ljavax/xml/stream/XMLInputFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    const v2, 0x186a0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "com.ctc.wstx.maxTextLength"

    invoke-virtual {v0, v3, v2}, Ljavax/xml/stream/XMLInputFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "com.ctc.wstx.maxAttributeSize"

    invoke-virtual {v0, v3, v2}, Ljavax/xml/stream/XMLInputFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "com.ctc.wstx.allowXml11EscapedCharsInXml10"

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Ljavax/xml/stream/XMLInputFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "javax.xml.stream.isNamespaceAware"

    invoke-virtual {v0, v2, v1}, Ljavax/xml/stream/XMLInputFactory;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Ljavax/xml/stream/XMLInputFactory;->createXMLStreamReader(Ljava/io/Reader;)Ljavax/xml/stream/XMLStreamReader;

    move-result-object p1

    iput-object p1, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    return-void
.end method

.method public static a(I)I
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_12

    if-eq p0, v0, :cond_10

    const/4 v0, 0x4

    if-eq p0, v0, :cond_f

    const/16 v2, 0x8

    if-eq p0, v2, :cond_e

    goto :goto_f

    :cond_e
    return v1

    :cond_f
    :goto_f
    return v0

    :cond_10
    const/4 p0, 0x3

    return p0

    :cond_12
    return v0
.end method


# virtual methods
.method public final defineEntityReplacementText(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final getAttributeCount()I
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getAttributeCount()I

    move-result v0

    return v0
.end method

.method public final getAttributeName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributeNamespace(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributePrefix(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributeType(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributeValue(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0, p1, p2}, Ljavax/xml/stream/XMLStreamReader;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getColumnNumber()I
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v0

    return v0
.end method

.method public final getDepth()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public final getEventType()I
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result v0

    invoke-static {v0}, Lkh/a;->a(I)I

    move-result v0

    return v0
.end method

.method public final getFeature(Ljava/lang/String;)Z
    .registers 2

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x0

    return p1
.end method

.method public final getInputEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getLineNumber()I
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v0

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getNamespace()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getNamespace(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getNamespaceCount(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final getNamespacePrefix(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getNamespaceUri(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getPositionDescription()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    invoke-interface {v1}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v1

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v0

    const-string v2, "line "

    const-string v3, ", column "

    invoke-static {v1, v2, v0, v3}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getPrefix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getPrefix()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getTextCharacters([I)[C
    .registers 5

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    const-string v0, ""

    :cond_a
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    if-eqz p1, :cond_17

    const/4 v1, 0x0

    aput v1, p1, v1

    const/4 v1, 0x1

    array-length v2, v0

    aput v2, p1, v1

    :cond_17
    return-object v0
.end method

.method public final isAttributeDefault(I)Z
    .registers 2

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x0

    return p1
.end method

.method public final isEmptyElementTag()Z
    .registers 3

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->isStartElement()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->isEndElement()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final isWhitespace()Z
    .registers 2

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->isWhiteSpace()Z

    move-result v0

    return v0
.end method

.method public final next()I
    .registers 9

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    const/16 v1, 0x8

    :try_start_4
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_e} :catch_f

    goto :goto_11

    :catch_f
    move-exception v2

    goto :goto_16

    :cond_11
    :goto_11
    invoke-static {v1}, Lkh/a;->a(I)I

    move-result v0

    return v0

    :goto_16
    instance-of v3, v2, Lcom/ctc/wstx/exc/WstxEOFException;

    const/4 v4, 0x1

    if-eqz v3, :cond_1e

    sget-object v0, Lag/g0;->c:Lcc/n;

    return v4

    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a8

    const-string v5, "maximum attribute size"

    invoke-static {v3, v5, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-ne v3, v4, :cond_a8

    :try_start_2c
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2f} :catch_30

    goto :goto_31

    :catch_30
    nop

    :goto_31
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-interface {v2}, Ljavax/xml/stream/Location;->getLineNumber()I

    :cond_3a
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    if-eqz v2, :cond_43

    invoke-interface {v2}, Ljavax/xml/stream/Location;->getColumnNumber()I

    :cond_43
    const/4 v2, 0x1

    :cond_44
    :goto_44
    if-lez v2, :cond_97

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_97

    const/4 v3, 0x0

    :try_start_4d
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v6

    if-eq v6, v4, :cond_66

    const/4 v7, 0x2

    if-eq v6, v7, :cond_60

    const/4 v7, 0x4

    if-eq v6, v7, :cond_5a

    goto :goto_44

    :cond_5a
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    goto :goto_44

    :catch_5e
    move-exception v6

    goto :goto_7b

    :cond_60
    add-int/lit8 v2, v2, -0x1

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    goto :goto_44

    :cond_66
    add-int/lit8 v2, v2, 0x1

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getAttributeCount()I

    move-result v6

    const/4 v7, 0x0

    :goto_70
    if-ge v7, v6, :cond_44

    invoke-interface {v0, v7}, Ljavax/xml/stream/XMLStreamReader;->getAttributeLocalName(I)Ljava/lang/String;

    invoke-interface {v0, v7}, Ljavax/xml/stream/XMLStreamReader;->getAttributeValue(I)Ljava/lang/String;
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_78} :catch_5e

    add-int/lit8 v7, v7, 0x1

    goto :goto_70

    :goto_7b
    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_88

    invoke-static {v7, v5, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-ne v7, v4, :cond_88

    goto :goto_44

    :cond_88
    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_97

    const-string v7, "Maximum attribute size"

    invoke-static {v6, v7, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-ne v3, v4, :cond_97

    goto :goto_44

    :cond_97
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a1

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v1

    :cond_a1
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Lkh/a;->a(I)I

    move-result v0

    return v0

    :cond_a8
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_b8

    invoke-interface {v1}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_b9

    :cond_b8
    move-object v1, v3

    :goto_b9
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v4

    if-eqz v4, :cond_c7

    invoke-interface {v4}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_c7
    :try_start_c7
    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object v0
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_cb} :catch_cc

    goto :goto_ce

    :catch_cc
    const-string v0, "n/a"

    :goto_ce
    new-instance v4, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "at l="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", col="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ev="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-static {v6, v0, v1, v5}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v4
.end method

.method public final nextTag()I
    .registers 4

    invoke-virtual {p0}, Lkh/a;->next()I

    move-result v0

    :goto_4
    const/4 v1, 0x4

    if-ne v0, v1, :cond_14

    iget-object v1, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v1}, Ljavax/xml/stream/XMLStreamReader;->isWhiteSpace()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Lkh/a;->next()I

    move-result v0

    goto :goto_4

    :cond_14
    const/4 v1, 0x2

    if-eq v0, v1, :cond_24

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1b

    goto :goto_24

    :cond_1b
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Expected start or end tag"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    :cond_24
    :goto_24
    return v0
.end method

.method public final nextText()Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lkh/a;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2e

    invoke-virtual {p0}, Lkh/a;->next()I

    move-result v0

    const/4 v1, 0x4

    const-string v3, ""

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lkh/a;->a:Ljavax/xml/stream/XMLStreamReader;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v3, v0

    :goto_1b
    invoke-virtual {p0}, Lkh/a;->next()I

    :cond_1e
    invoke-virtual {p0}, Lkh/a;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_26

    return-object v3

    :cond_26
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Expected END_TAG after text"

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    :cond_2e
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Parser must be on START_TAG to read next text"

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final nextToken()I
    .registers 2

    invoke-virtual {p0}, Lkh/a;->next()I

    move-result v0

    return v0
.end method

.method public final require(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final setFeature(Ljava/lang/String;Z)V
    .registers 3

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    .registers 3

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final setInput(Ljava/io/Reader;)V
    .registers 2

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method
