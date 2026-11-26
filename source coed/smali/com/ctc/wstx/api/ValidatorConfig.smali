###### Class com.ctc.wstx.api.ValidatorConfig (com.ctc.wstx.api.ValidatorConfig)
.class public final Lcom/ctc/wstx/api/ValidatorConfig;
.super Lcom/ctc/wstx/api/CommonConfig;


# static fields
.field static final sInstance:Lcom/ctc/wstx/api/ValidatorConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/api/ValidatorConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/api/ValidatorConfig;-><init>(Lcom/ctc/wstx/api/ValidatorConfig;)V

    sput-object v0, Lcom/ctc/wstx/api/ValidatorConfig;->sInstance:Lcom/ctc/wstx/api/ValidatorConfig;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/api/ValidatorConfig;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;-><init>(Lcom/ctc/wstx/api/CommonConfig;)V

    return-void
.end method

.method public static createDefaults()Lcom/ctc/wstx/api/ValidatorConfig;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/api/ValidatorConfig;->sInstance:Lcom/ctc/wstx/api/ValidatorConfig;

    return-object v0
.end method

.method public static bridge synthetic getImplName()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/api/CommonConfig;->getImplName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static bridge synthetic getImplVersion()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/api/CommonConfig;->getImplVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic doesSupportXml11()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXml11()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic doesSupportXmlId()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXmlId()Z

    move-result v0

    return v0
.end method

.method public findPropertyId(Ljava/lang/String;)I
    .registers 2

    const/4 p1, -0x1

    return p1
.end method

.method public getProperty(I)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic isPropertySupported(Ljava/lang/String;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic returnNullForDefaultNamespace()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->returnNullForDefaultNamespace()Z

    move-result v0

    return v0
.end method

.method public setProperty(Ljava/lang/String;ILjava/lang/Object;)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/api/CommonConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
