###### Class com.ctc.wstx.api.CommonConfig (com.ctc.wstx.api.CommonConfig)
.class abstract Lcom/ctc/wstx/api/CommonConfig;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLStreamProperties;


# static fields
.field static final CPROP_IMPL_NAME:I = 0x1

.field static final CPROP_IMPL_VERSION:I = 0x2

.field static final CPROP_RETURN_NULL_FOR_DEFAULT_NAMESPACE:I = 0x5

.field static final CPROP_SUPPORTS_XML11:I = 0x3

.field static final CPROP_SUPPORT_XMLID:I = 0x4

.field protected static final IMPL_NAME:Ljava/lang/String; = "woodstox"

.field protected static final IMPL_VERSION:Ljava/lang/String; = "5.0"

.field static final sStdProperties:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected mReturnNullForDefaultNamespace:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/api/CommonConfig;->sStdProperties:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "org.codehaus.stax2.implVersion"

    const/4 v3, 0x2

    const-string v4, "org.codehaus.stax2.implName"

    invoke-static {v0, v4, v1, v3, v2}, Landroidx/appcompat/widget/y;->i(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;)V

    const-string v2, "org.codehaus.stax2.supportXmlId"

    const/4 v3, 0x4

    const/4 v4, 0x3

    const-string v5, "org.codehaus.stax2.supportsXml11"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "com.ctc.wstx.returnNullForDefaultNamespace"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "http://java.sun.com/xml/stream/properties/implementation-name"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/api/CommonConfig;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_c

    const-string p1, "com.ctc.wstx.returnNullForDefaultNamespace"

    invoke-static {p1}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    goto :goto_e

    :cond_c
    iget-boolean p1, p1, Lcom/ctc/wstx/api/CommonConfig;->mReturnNullForDefaultNamespace:Z

    :goto_e
    iput-boolean p1, p0, Lcom/ctc/wstx/api/CommonConfig;->mReturnNullForDefaultNamespace:Z

    return-void
.end method

.method public static getImplName()Ljava/lang/String;
    .registers 1

    const-string v0, "woodstox"

    return-object v0
.end method

.method public static getImplVersion()Ljava/lang/String;
    .registers 1

    const-string v0, "5.0"

    return-object v0
.end method


# virtual methods
.method public doesSupportXml11()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public doesSupportXmlId()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public abstract findPropertyId(Ljava/lang/String;)I
.end method

.method public findStdPropertyId(Ljava/lang/String;)I
    .registers 3

    sget-object v0, Lcom/ctc/wstx/api/CommonConfig;->sStdProperties:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_c

    const/4 p1, -0x1

    return p1

    :cond_c
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public abstract getProperty(I)Ljava/lang/Object;
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findPropertyId(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/CommonConfig;->getProperty(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findStdPropertyId(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_16

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->reportUnknownProperty(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_16
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/CommonConfig;->getStdProperty(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getStdProperty(I)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_44

    const/4 v0, 0x2

    if-eq p1, v0, :cond_41

    const/4 v0, 0x3

    if-eq p1, v0, :cond_35

    const/4 v0, 0x4

    if-eq p1, v0, :cond_29

    const/4 v0, 0x5

    if-ne p1, v0, :cond_1b

    invoke-virtual {p0}, Lcom/ctc/wstx/api/CommonConfig;->returnNullForDefaultNamespace()Z

    move-result p1

    if-eqz p1, :cond_18

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_18
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error: no handler for property with internal id "

    const-string v2, "."

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_29
    invoke-virtual {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXmlId()Z

    move-result p1

    if-eqz p1, :cond_32

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_32
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_35
    invoke-virtual {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXml11()Z

    move-result p1

    if-eqz p1, :cond_3e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_3e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_41
    const-string p1, "5.0"

    return-object p1

    :cond_44
    const-string p1, "woodstox"

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findPropertyId(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_f

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findStdPropertyId(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    return p1

    :cond_f
    :goto_f
    const/4 p1, 0x1

    return p1
.end method

.method public reportUnknownProperty(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unrecognized property \'"

    const-string v2, "\'"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public returnNullForDefaultNamespace()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/api/CommonConfig;->mReturnNullForDefaultNamespace:Z

    return v0
.end method

.method public safeGetProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findPropertyId(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/CommonConfig;->getProperty(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findStdPropertyId(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_13

    const/4 p1, 0x0

    return-object p1

    :cond_13
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->getStdProperty(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract setProperty(Ljava/lang/String;ILjava/lang/Object;)Z
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findPropertyId(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/api/CommonConfig;->setProperty(Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p1

    return p1

    :cond_b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->findStdPropertyId(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_16

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->reportUnknownProperty(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_16
    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/api/CommonConfig;->setStdProperty(Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setStdProperty(Ljava/lang/String;ILjava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x5

    if-eq p2, v0, :cond_5

    const/4 p1, 0x0

    return p1

    :cond_5
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/api/CommonConfig;->mReturnNullForDefaultNamespace:Z

    const/4 p1, 0x1

    return p1
.end method
