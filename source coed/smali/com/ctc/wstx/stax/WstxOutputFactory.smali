###### Class com.ctc.wstx.stax.WstxOutputFactory (com.ctc.wstx.stax.WstxOutputFactory)
.class public Lcom/ctc/wstx/stax/WstxOutputFactory;
.super Lorg/codehaus/stax2/XMLOutputFactory2;

# interfaces
.implements Lcom/ctc/wstx/cfg/OutputConfigFlags;


# instance fields
.field protected final mConfig:Lcom/ctc/wstx/api/WriterConfig;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/XMLOutputFactory2;-><init>()V

    invoke-static {}, Lcom/ctc/wstx/api/WriterConfig;->createFullDefaults()Lcom/ctc/wstx/api/WriterConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    return-void
.end method

.method private createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->createNonShared()Lcom/ctc/wstx/api/WriterConfig;

    move-result-object v3

    if-nez p4, :cond_14

    iget-object p4, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {p4}, Lcom/ctc/wstx/api/WriterConfig;->willAutoCloseOutput()Z

    move-result p4

    if-eqz p4, :cond_11

    goto :goto_14

    :cond_11
    const/4 p4, 0x0

    const/4 v5, 0x0

    goto :goto_16

    :cond_14
    :goto_14
    const/4 p4, 0x1

    const/4 v5, 0x1

    :goto_16
    if-nez p2, :cond_63

    const-string p2, "US-ASCII"

    const-string p4, "ISO-8859-1"

    const-string v0, "UTF-8"

    if-nez p3, :cond_22

    move-object v4, v0

    goto :goto_2d

    :cond_22
    if-eq p3, v0, :cond_2c

    if-eq p3, p4, :cond_2c

    if-eq p3, p2, :cond_2c

    invoke-static {p3}, Lcom/ctc/wstx/io/CharsetNames;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_2c
    move-object v4, p3

    :goto_2d
    if-ne v4, v0, :cond_40

    :try_start_2f
    new-instance v2, Lcom/ctc/wstx/io/UTF8Writer;

    invoke-direct {v2, v3, p1, v5}, Lcom/ctc/wstx/io/UTF8Writer;-><init>(Lcom/ctc/wstx/api/WriterConfig;Ljava/io/OutputStream;Z)V

    new-instance v1, Lcom/ctc/wstx/sw/BufferingXmlWriter;

    const/16 v7, 0x10

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;-><init>(Ljava/io/Writer;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;ZLjava/io/OutputStream;I)V

    goto :goto_72

    :catch_3d
    move-exception v0

    move-object p1, v0

    goto :goto_5d

    :cond_40
    move-object v6, p1

    if-ne v4, p4, :cond_49

    new-instance v1, Lcom/ctc/wstx/sw/ISOLatin1XmlWriter;

    invoke-direct {v1, v6, v3, v5}, Lcom/ctc/wstx/sw/ISOLatin1XmlWriter;-><init>(Ljava/io/OutputStream;Lcom/ctc/wstx/api/WriterConfig;Z)V

    goto :goto_72

    :cond_49
    if-ne v4, p2, :cond_51

    new-instance v1, Lcom/ctc/wstx/sw/AsciiXmlWriter;

    invoke-direct {v1, v6, v3, v5}, Lcom/ctc/wstx/sw/AsciiXmlWriter;-><init>(Ljava/io/OutputStream;Lcom/ctc/wstx/api/WriterConfig;Z)V

    goto :goto_72

    :cond_51
    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-direct {v2, v6, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    new-instance v1, Lcom/ctc/wstx/sw/BufferingXmlWriter;

    const/4 v7, -0x1

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;-><init>(Ljava/io/Writer;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;ZLjava/io/OutputStream;I)V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_5c} :catch_3d

    goto :goto_72

    :goto_5d
    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {p2, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_63
    if-nez p3, :cond_69

    invoke-static {p2}, Lcom/ctc/wstx/io/CharsetNames;->findEncodingFor(Ljava/io/Writer;)Ljava/lang/String;

    move-result-object p3

    :cond_69
    move-object v4, p3

    :try_start_6a
    new-instance v1, Lcom/ctc/wstx/sw/BufferingXmlWriter;

    const/4 v6, 0x0

    const/4 v7, -0x1

    move-object v2, p2

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;-><init>(Ljava/io/Writer;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;ZLjava/io/OutputStream;I)V
    :try_end_72
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_72} :catch_77

    :goto_72
    invoke-virtual {p0, v4, v3, v1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;Lcom/ctc/wstx/sw/XmlWriter;)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :catch_77
    move-exception v0

    move-object p1, v0

    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {p2, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private createSW(Ljavax/xml/transform/Result;)Lorg/codehaus/stax2/XMLStreamWriter2;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    instance-of v0, p1, Lorg/codehaus/stax2/io/Stax2Result;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1f

    check-cast p1, Lorg/codehaus/stax2/io/Stax2Result;

    :try_start_8
    invoke-virtual {p1}, Lorg/codehaus/stax2/io/Stax2Result;->constructOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    if-nez v0, :cond_15

    invoke-virtual {p1}, Lorg/codehaus/stax2/io/Stax2Result;->constructWriter()Ljava/io/Writer;

    move-result-object p1
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_12} :catch_13

    goto :goto_16

    :catch_13
    move-exception p1

    goto :goto_19

    :cond_15
    move-object p1, v2

    :goto_16
    move-object v3, v2

    :goto_17
    const/4 v4, 0x1

    goto :goto_4c

    :goto_19
    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_1f
    instance-of v0, p1, Ljavax/xml/transform/stream/StreamResult;

    if-eqz v0, :cond_37

    check-cast p1, Ljavax/xml/transform/stream/StreamResult;

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamResult;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamResult;->getSystemId()Ljava/lang/String;

    move-result-object v3

    if-nez v0, :cond_34

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamResult;->getWriter()Ljava/io/Writer;

    move-result-object p1

    goto :goto_35

    :cond_34
    move-object p1, v2

    :goto_35
    const/4 v4, 0x0

    goto :goto_4c

    :cond_37
    instance-of v0, p1, Ljavax/xml/transform/sax/SAXResult;

    if-eqz v0, :cond_86

    check-cast p1, Ljavax/xml/transform/sax/SAXResult;

    invoke-virtual {p1}, Ljavax/xml/transform/sax/SAXResult;->getSystemId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_7e

    move-object p1, v2

    move-object v0, p1

    goto :goto_17

    :goto_4c
    if-eqz v0, :cond_53

    invoke-direct {p0, v0, v2, v2, v4}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :cond_53
    if-eqz p1, :cond_5a

    invoke-direct {p0, v2, p1, v2, v4}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :cond_5a
    if-eqz v3, :cond_76

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_76

    :try_start_62
    invoke-static {v3}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->outputStreamFromURL(Ljava/net/URL;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_6a} :catch_6f

    invoke-direct {p0, p1, v2, v2, v1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :catch_6f
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_76
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    const-string v0, "Can not create Stax writer for passed-in Result -- neither writer, output stream or system id was accessible"

    invoke-direct {p1, v0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7e
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    const-string v0, "Can not create a stream writer for a SAXResult that does not have System Id (support for using SAX input source not implemented)"

    invoke-direct {p1, v0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    instance-of v0, p1, Ljavax/xml/transform/dom/DOMResult;

    if-eqz v0, :cond_97

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->createNonShared()Lcom/ctc/wstx/api/WriterConfig;

    move-result-object v0

    check-cast p1, Ljavax/xml/transform/dom/DOMResult;

    invoke-static {v0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->createFrom(Lcom/ctc/wstx/api/WriterConfig;Ljavax/xml/transform/dom/DOMResult;)Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;

    move-result-object p1

    return-object p1

    :cond_97
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not instantiate a writer for XML result type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " (unrecognized type)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public configureForRobustness()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->configureForRobustness()V

    return-void
.end method

.method public configureForSpeed()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->configureForSpeed()V

    return-void
.end method

.method public configureForXmlConformance()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->configureForXmlConformance()V

    return-void
.end method

.method public createSW(Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;Lcom/ctc/wstx/sw/XmlWriter;)Lorg/codehaus/stax2/XMLStreamWriter2;
    .registers 5

    invoke-virtual {p2}, Lcom/ctc/wstx/api/WriterConfig;->willSupportNamespaces()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p2}, Lcom/ctc/wstx/api/WriterConfig;->automaticNamespacesEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;

    invoke-direct {v0, p3, p1, p2}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    return-object v0

    :cond_12
    new-instance v0, Lcom/ctc/wstx/sw/SimpleNsStreamWriter;

    invoke-direct {v0, p3, p1, p2}, Lcom/ctc/wstx/sw/SimpleNsStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    return-object v0

    :cond_18
    new-instance v0, Lcom/ctc/wstx/sw/NonNsStreamWriter;

    invoke-direct {v0, p3, p1, p2}, Lcom/ctc/wstx/sw/NonNsStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    return-object v0
.end method

.method public createXMLEventWriter(Ljava/io/OutputStream;)Ljavax/xml/stream/XMLEventWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createXMLEventWriter(Ljava/io/OutputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLEventWriter;

    move-result-object p1

    return-object p1
.end method

.method public createXMLEventWriter(Ljava/io/OutputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLEventWriter;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_e

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, p2, v2}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;-><init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-object v0

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null OutputStream is not a valid argument"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createXMLEventWriter(Ljava/io/Writer;)Ljavax/xml/stream/XMLEventWriter;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_e

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, p1, v2, v1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;-><init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-object v0

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null Writer is not a valid argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createXMLEventWriter(Ljava/io/Writer;Ljava/lang/String;)Ljavax/xml/stream/XMLEventWriter;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v1, p1, p2, v2}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;-><init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-object v0
.end method

.method public createXMLEventWriter(Ljavax/xml/stream/XMLStreamWriter;)Ljavax/xml/stream/XMLEventWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Lorg/codehaus/stax2/ri/Stax2WriterAdapter;->wrapIfNecessary(Ljavax/xml/stream/XMLStreamWriter;)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;-><init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-object v0
.end method

.method public createXMLEventWriter(Ljavax/xml/transform/Result;)Ljavax/xml/stream/XMLEventWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljavax/xml/transform/Result;)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;-><init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-object v0
.end method

.method public createXMLStreamWriter(Ljava/io/OutputStream;)Ljavax/xml/stream/XMLStreamWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createXMLStreamWriter(Ljava/io/OutputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLStreamWriter;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamWriter(Ljava/io/OutputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLStreamWriter;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_9

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, p2, v1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null OutputStream is not a valid argument"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createXMLStreamWriter(Ljava/io/Writer;)Ljavax/xml/stream/XMLStreamWriter;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_9

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v1, v0}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1

    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null Writer is not a valid argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createXMLStreamWriter(Ljavax/xml/transform/Result;)Ljavax/xml/stream/XMLStreamWriter;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljavax/xml/transform/Result;)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamWriter(Ljava/io/Writer;Ljava/lang/String;)Lorg/codehaus/stax2/XMLStreamWriter2;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/ctc/wstx/stax/WstxOutputFactory;->createSW(Ljava/io/OutputStream;Ljava/io/Writer;Ljava/lang/String;Z)Lorg/codehaus/stax2/XMLStreamWriter2;

    move-result-object p1

    return-object p1
.end method

.method public getConfig()Lcom/ctc/wstx/api/WriterConfig;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxOutputFactory;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/WriterConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method
