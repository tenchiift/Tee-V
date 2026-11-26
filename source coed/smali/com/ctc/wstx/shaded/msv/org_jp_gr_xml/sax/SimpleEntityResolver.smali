###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.SimpleEntityResolver (com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.SimpleEntityResolver)
.class public Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/EntityResolver;


# instance fields
.field private publicIds_:Ljava/util/Map;

.field private relativeSystemIds_:Ljava/util/List;

.field private systemIds_:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [[Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->_init([[Ljava/lang/String;[[Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>([[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->_init([[Ljava/lang/String;[[Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>([[Ljava/lang/String;[[Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->_init([[Ljava/lang/String;[[Ljava/lang/String;)V

    return-void
.end method

.method private _getURIBySystemId(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_12
    if-ge v1, v0, :cond_2e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_2e
    const/4 p1, 0x0

    return-object p1
.end method

.method private _init([[Ljava/lang/String;[[Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_19

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_a
    array-length v3, p1

    if-ge v2, v3, :cond_19

    aget-object v3, p1, v2

    aget-object v4, v3, v1

    aget-object v3, v3, v0

    invoke-virtual {p0, v4, v3}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addSystemId(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_19
    if-eqz p2, :cond_2b

    const/4 p1, 0x0

    :goto_1c
    array-length v2, p2

    if-ge p1, v2, :cond_2b

    aget-object v2, p2, p1

    aget-object v3, v2, v1

    aget-object v2, v2, v0

    invoke-virtual {p0, v3, v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addPublicId(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1c

    :cond_2b
    return-void
.end method

.method private _isExist(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const-string p1, "file"

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {v1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_19} :catch_1b

    const/4 p1, 0x1

    return p1

    :catch_1b
    :cond_1b
    return v0
.end method


# virtual methods
.method public addPublicId(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addSystemId(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->systemIds_:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->relativeSystemIds_:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 4

    if-eqz p2, :cond_e

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->_isExist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance p1, Lorg/xml/sax/InputSource;

    invoke-direct {p1, p2}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_e
    const/4 v0, 0x0

    if-eqz p1, :cond_22

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->publicIds_:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_21

    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_21
    return-object v0

    :cond_22
    if-eqz p2, :cond_36

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->_getURIBySystemId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_30

    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_30
    new-instance p1, Lorg/xml/sax/InputSource;

    invoke-direct {p1, p2}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_36
    return-object v0
.end method
