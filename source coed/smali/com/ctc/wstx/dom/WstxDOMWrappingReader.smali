###### Class com.ctc.wstx.dom.WstxDOMWrappingReader (com.ctc.wstx.dom.WstxDOMWrappingReader)
.class public Lcom/ctc/wstx/dom/WstxDOMWrappingReader;
.super Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;


# instance fields
.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;


# direct methods
.method public constructor <init>(Ljavax/xml/transform/dom/DOMSource;Lcom/ctc/wstx/api/ReaderConfig;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result v0

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willCoalesceText()Z

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;-><init>(Ljavax/xml/transform/dom/DOMSource;ZZ)V

    iput-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->hasInternNamesBeenEnabled()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_17

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->setInternNames(Z)V

    :cond_17
    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->hasInternNsURIsBeenEnabled()Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->setInternNsURIs(Z)V

    :cond_20
    return-void
.end method

.method public static createFrom(Ljavax/xml/transform/dom/DOMSource;Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/dom/WstxDOMWrappingReader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;-><init>(Ljavax/xml/transform/dom/DOMSource;Lcom/ctc/wstx/api/ReaderConfig;)V

    return-object v0
.end method


# virtual methods
.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    const-string v0, "javax.xml.stream.entities"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    :cond_b
    const-string v0, "javax.xml.stream.notations"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public throwStreamException(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_8

    new-instance p2, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8
    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method
