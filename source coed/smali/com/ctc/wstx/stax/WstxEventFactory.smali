###### Class com.ctc.wstx.stax.WstxEventFactory (com.ctc.wstx.stax.WstxEventFactory)
.class public final Lcom/ctc/wstx/stax/WstxEventFactory;
.super Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;-><init>()V

    invoke-static {}, Lcom/ctc/wstx/io/WstxInputLocation;->getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    invoke-super {p0, v0}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->setLocation(Ljavax/xml/stream/Location;)V

    return-void
.end method

.method private static immutableLocation(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/io/WstxInputLocation;
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/ctc/wstx/io/WstxInputLocation;

    if-ne v1, v2, :cond_f

    check-cast p0, Lcom/ctc/wstx/io/WstxInputLocation;

    return-object p0

    :cond_f
    instance-of v1, p0, Lorg/codehaus/stax2/XMLStreamLocation2;

    if-eqz v1, :cond_1e

    move-object v0, p0

    check-cast v0, Lorg/codehaus/stax2/XMLStreamLocation2;

    invoke-interface {v0}, Lorg/codehaus/stax2/XMLStreamLocation2;->getContext()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/stax/WstxEventFactory;->immutableLocation(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    :cond_1e
    move-object v2, v0

    new-instance v1, Lcom/ctc/wstx/io/WstxInputLocation;

    invoke-interface {p0}, Ljavax/xml/stream/Location;->getPublicId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Ljavax/xml/stream/Location;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Ljavax/xml/stream/Location;->getCharacterOffset()I

    move-result v0

    int-to-long v5, v0

    invoke-interface {p0}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v7

    invoke-interface {p0}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v8

    invoke-direct/range {v1 .. v8}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Ljava/lang/String;JII)V

    return-object v1
.end method


# virtual methods
.method public createDTD(Ljava/lang/String;)Ljavax/xml/stream/events/DTD;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/evt/WDTD;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WDTD;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public createQName(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 4

    new-instance v0, Ljavax/xml/namespace/QName;

    invoke-direct {v0, p1, p2}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 5

    new-instance v0, Ljavax/xml/namespace/QName;

    invoke-direct {v0, p1, p2, p3}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")",
            "Ljavax/xml/stream/events/StartElement;"
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/evt/SimpleStartElement;->construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Lcom/ctc/wstx/evt/SimpleStartElement;

    move-result-object p1

    return-object p1
.end method

.method public setLocation(Ljavax/xml/stream/Location;)V
    .registers 2

    if-nez p1, :cond_7

    invoke-static {}, Lcom/ctc/wstx/io/WstxInputLocation;->getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object p1

    goto :goto_b

    :cond_7
    invoke-static {p1}, Lcom/ctc/wstx/stax/WstxEventFactory;->immutableLocation(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object p1

    :goto_b
    invoke-super {p0, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->setLocation(Ljavax/xml/stream/Location;)V

    return-void
.end method
