###### Class com.ctc.wstx.shaded.msv_core.writer.XMLWriter (com.ctc.wstx.shaded.msv_core.writer.XMLWriter)
.class public Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;
.super Ljava/lang/Object;


# instance fields
.field protected handler:Lorg/xml/sax/DocumentHandler;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public characters(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->handler:Lorg/xml/sax/DocumentHandler;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, p1}, Lorg/xml/sax/DocumentHandler;->characters([CII)V
    :try_end_e
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;-><init>(Lorg/xml/sax/SAXException;)V

    throw v0
.end method

.method public element(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public element(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public end(Ljava/lang/String;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->handler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0, p1}, Lorg/xml/sax/DocumentHandler;->endElement(Ljava/lang/String;)V
    :try_end_5
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;-><init>(Lorg/xml/sax/SAXException;)V

    throw v0
.end method

.method public getDocumentHandler()Lorg/xml/sax/DocumentHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->handler:Lorg/xml/sax/DocumentHandler;

    return-object v0
.end method

.method public setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->handler:Lorg/xml/sax/DocumentHandler;

    return-void
.end method

.method public start(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public start(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 8

    new-instance v0, Lorg/xml/sax/helpers/AttributeListImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/AttributeListImpl;-><init>()V

    const/4 v1, 0x0

    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_17

    aget-object v2, p2, v1

    add-int/lit8 v3, v1, 0x1

    aget-object v3, p2, v3

    const-string v4, ""

    invoke-virtual {v0, v2, v4, v3}, Lorg/xml/sax/helpers/AttributeListImpl;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_6

    :cond_17
    :try_start_17
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->handler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {p2, p1, v0}, Lorg/xml/sax/DocumentHandler;->startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    :try_end_1c
    .catch Lorg/xml/sax/SAXException; {:try_start_17 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2
.end method
