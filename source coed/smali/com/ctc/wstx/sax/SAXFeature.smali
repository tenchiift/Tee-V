###### Class com.ctc.wstx.sax.SAXFeature (com.ctc.wstx.sax.SAXFeature)
.class public final Lcom/ctc/wstx/sax/SAXFeature;
.super Ljava/lang/Object;


# static fields
.field static final EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

.field static final EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

.field static final IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

.field static final JDK_SECURE_PROCESSING:Lcom/ctc/wstx/sax/SAXFeature;

.field static final LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

.field static final NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

.field static final NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

.field static final RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

.field public static final STD_FEATURE_PREFIX:Ljava/lang/String; = "http://xml.org/sax/features/"

.field static final STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

.field static final UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

.field static final USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

.field static final USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

.field static final USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

.field static final VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

.field static final XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

.field static final XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

.field static final sInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/sax/SAXFeature;",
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

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->sInstances:Ljava/util/HashMap;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "external-general-entities"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "external-parameter-entities"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "is-standalone"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "lexical-handler/parameter-entities"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "namespaces"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "namespace-prefixes"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "resolve-dtd-uris"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "string-interning"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "unicode-normalization-checking"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "use-attributes2"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "use-locator2"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "use-entity-resolver2"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "validation"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "xmlns-uris"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "xml-1.1"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

    new-instance v0, Lcom/ctc/wstx/sax/SAXFeature;

    const-string v1, "http://javax.xml.XMLConstants/feature/secure-processing"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/sax/SAXFeature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/sax/SAXFeature;->JDK_SECURE_PROCESSING:Lcom/ctc/wstx/sax/SAXFeature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sax/SAXFeature;->mSuffix:Ljava/lang/String;

    sget-object v0, Lcom/ctc/wstx/sax/SAXFeature;->sInstances:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static findBySuffix(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/sax/SAXFeature;->sInstances:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ctc/wstx/sax/SAXFeature;

    return-object p0
.end method

.method public static findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;
    .registers 2

    const-string v0, "http://xml.org/sax/features/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0x1c

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/sax/SAXFeature;->findBySuffix(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object p0

    return-object p0

    :cond_13
    invoke-static {p0}, Lcom/ctc/wstx/sax/SAXFeature;->findBySuffix(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getSuffix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/SAXFeature;->mSuffix:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://xml.org/sax/features/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/sax/SAXFeature;->mSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
