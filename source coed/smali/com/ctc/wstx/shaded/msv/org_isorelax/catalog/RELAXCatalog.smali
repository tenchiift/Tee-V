###### Class com.ctc.wstx.shaded.msv.org_isorelax.catalog.RELAXCatalog (com.ctc.wstx.shaded.msv.org_isorelax.catalog.RELAXCatalog)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;
.super Ljava/lang/Object;


# instance fields
.field private grammars_:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "http://www.iso-relax.org/catalog"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;->grammars_:Ljava/util/Map;

    const-string v0, "/catalog.xml"

    invoke-static {p1, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog$CatalogHandler;

    invoke-direct {v1, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog$CatalogHandler;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;)V

    invoke-virtual {v0, p1, v1}, Ljavax/xml/parsers/SAXParser;->parse(Ljava/lang/String;Lorg/xml/sax/helpers/DefaultHandler;)V

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;->grammars_:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public getGrammar(Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;->grammars_:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.catalog.RELAXCatalog.CatalogHandler (com.ctc.wstx.shaded.msv.org_isorelax.catalog.RELAXCatalog$CatalogHandler)
.class Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog$CatalogHandler;
.super Lorg/xml/sax/helpers/DefaultHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CatalogHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog$CatalogHandler;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5

    const-string p1, "uri"

    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "grammar"

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog$CatalogHandler;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;

    invoke-static {p3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;->access$000(Lcom/ctc/wstx/shaded/msv/org_isorelax/catalog/RELAXCatalog;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
