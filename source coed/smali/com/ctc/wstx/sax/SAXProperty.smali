###### Class com.ctc.wstx.sax.SAXProperty (com.ctc.wstx.sax.SAXProperty)
.class public final Lcom/ctc/wstx/sax/SAXProperty;
.super Ljava/lang/Object;


# static fields
.field public static final DECLARATION_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

.field public static final DOCUMENT_XML_VERSION:Lcom/ctc/wstx/sax/SAXProperty;

.field public static final DOM_NODE:Lcom/ctc/wstx/sax/SAXProperty;

.field public static final LEXICAL_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

.field public static final STD_PROPERTY_PREFIX:Ljava/lang/String; = "http://xml.org/sax/properties/"

.field static final XML_STRING:Lcom/ctc/wstx/sax/SAXProperty;

.field static final sInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/sax/SAXProperty;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mSuffix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->sInstances:Ljava/util/HashMap;

    new-instance v0, Lcom/ctc/wstx/sax/SAXProperty;

    const-string v1, "declaration-handler"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXProperty;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->DECLARATION_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    new-instance v0, Lcom/ctc/wstx/sax/SAXProperty;

    const-string v1, "document-xml-version"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXProperty;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->DOCUMENT_XML_VERSION:Lcom/ctc/wstx/sax/SAXProperty;

    new-instance v0, Lcom/ctc/wstx/sax/SAXProperty;

    const-string v1, "dom-node"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXProperty;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->DOM_NODE:Lcom/ctc/wstx/sax/SAXProperty;

    new-instance v0, Lcom/ctc/wstx/sax/SAXProperty;

    const-string v1, "lexical-handler"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXProperty;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->LEXICAL_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    new-instance v0, Lcom/ctc/wstx/sax/SAXProperty;

    const-string v1, "xml-string"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXProperty;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXProperty;->XML_STRING:Lcom/ctc/wstx/sax/SAXProperty;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sax/SAXProperty;->mSuffix:Ljava/lang/String;

    sget-object v0, Lcom/ctc/wstx/sax/SAXProperty;->sInstances:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static findBySuffix(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXProperty;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/sax/SAXProperty;->sInstances:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ctc/wstx/sax/SAXProperty;

    return-object p0
.end method

.method public static findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXProperty;
    .registers 2

    const-string v0, "http://xml.org/sax/properties/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/sax/SAXProperty;->findBySuffix(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXProperty;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getSuffix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/SAXProperty;->mSuffix:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://xml.org/sax/properties/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/sax/SAXProperty;->mSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
