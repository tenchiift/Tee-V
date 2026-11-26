###### Class com.applovin.impl.z7 (com.applovin.impl.z7)
.class public Lcom/applovin/impl/z7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/s4;


# instance fields
.field private a:Lcom/applovin/impl/z7$a;

.field private b:Landroid/net/Uri;

.field private c:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/applovin/impl/q8;Lcom/applovin/impl/z7;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/z7;
    .registers 5

    if-eqz p0, :cond_96

    if-eqz p2, :cond_8e

    if-eqz p1, :cond_7

    goto :goto_c

    :cond_7
    :try_start_7
    new-instance p1, Lcom/applovin/impl/z7;

    invoke-direct {p1}, Lcom/applovin/impl/z7;-><init>()V

    :goto_c
    iget-object v0, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    if-nez v0, :cond_70

    iget-object v0, p1, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_70

    const-string v0, "StaticResource"

    invoke-static {p0, v0}, Lcom/applovin/impl/z7;->a(Lcom/applovin/impl/q8;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    iput-object p0, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    sget-object p0, Lcom/applovin/impl/z7$a;->b:Lcom/applovin/impl/z7$a;

    iput-object p0, p1, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    return-object p1

    :catchall_2f
    move-exception p0

    goto :goto_71

    :cond_31
    const-string v0, "IFrameResource"

    invoke-static {p0, v0}, Lcom/applovin/impl/z7;->a(Lcom/applovin/impl/q8;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_51

    sget-object p0, Lcom/applovin/impl/z7$a;->c:Lcom/applovin/impl/z7$a;

    iput-object p0, p1, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    invoke-static {v0}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4e

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    iput-object p0, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    return-object p1

    :cond_4e
    iput-object v0, p1, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    return-object p1

    :cond_51
    const-string v0, "HTMLResource"

    invoke-static {p0, v0}, Lcom/applovin/impl/z7;->a(Lcom/applovin/impl/q8;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    sget-object v0, Lcom/applovin/impl/z7$a;->d:Lcom/applovin/impl/z7$a;

    iput-object v0, p1, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    invoke-static {p0}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    iput-object p0, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    return-object p1

    :cond_6e
    iput-object p0, p1, Lcom/applovin/impl/z7;->c:Ljava/lang/String;
    :try_end_70
    .catchall {:try_start_7 .. :try_end_70} :catchall_2f

    :cond_70
    return-object p1

    :goto_71
    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    const-string v0, "VastNonVideoResource"

    if-eqz p1, :cond_85

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    const-string v1, "Error occurred while initializing"

    invoke-virtual {p1, v0, v1, p0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_85
    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object p1

    invoke-virtual {p1, v0, p0}, Lcom/applovin/impl/s1;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0

    :cond_8e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No sdk specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_96
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No node specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/z7;
    .registers 5

    const/4 p1, 0x0

    if-nez p0, :cond_4

    return-object p1

    :cond_4
    const-string v0, "type"

    invoke-static {p0, v0, p1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    move-object v0, p1

    goto :goto_12

    :cond_e
    invoke-static {v0}, Lcom/applovin/impl/z7$a;->valueOf(Ljava/lang/String;)Lcom/applovin/impl/z7$a;

    move-result-object v0

    :goto_12
    const-string v1, "resource_uri"

    invoke-static {p0, v1, p1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_24

    :cond_23
    move-object v1, p1

    :goto_24
    new-instance v2, Lcom/applovin/impl/z7;

    invoke-direct {v2}, Lcom/applovin/impl/z7;-><init>()V

    iput-object v0, v2, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    iput-object v1, v2, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    const-string v0, "resource_contents"

    invoke-static {p0, v0, p1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    return-object v2
.end method

.method private static a(Lcom/applovin/impl/q8;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/applovin/impl/q8;->c(Ljava/lang/String;)Lcom/applovin/impl/q8;

    move-result-object p0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lcom/applovin/impl/q8;->d()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    move-object v1, v2

    goto :goto_10

    :cond_c
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_10
    const-string v3, "type"

    invoke-static {v0, v3, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    if-nez v1, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1e
    const-string v1, "resource_uri"

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    const-string v2, "resource_contents"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public a(Landroid/net/Uri;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    return-object v0
.end method

.method public c()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    return-object v0
.end method

.method public d()Lcom/applovin/impl/z7$a;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/applovin/impl/z7;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/applovin/impl/z7;

    iget-object v1, p0, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    iget-object v3, p1, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    if-eqz v1, :cond_20

    iget-object v3, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    invoke-virtual {v1, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_24

    :cond_20
    iget-object v1, p1, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    if-eqz v1, :cond_25

    :goto_24
    return v2

    :cond_25
    iget-object v1, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    iget-object p1, p1, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    if-eqz v1, :cond_30

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_30
    if-nez p1, :cond_33

    return v0

    :cond_33
    return v2
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Landroid/net/Uri;->hashCode()I

    move-result v2

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :cond_22
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VastNonVideoResource{type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/z7;->a:Lcom/applovin/impl/z7$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", resourceUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/z7;->b:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", resourceContents=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/z7;->c:Ljava/lang/String;

    const-string v2, "\'}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.applovin.impl.z7.a (com.applovin.impl.z7$a)
.class public final enum Lcom/applovin/impl/z7$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/z7$a;

.field public static final enum b:Lcom/applovin/impl/z7$a;

.field public static final enum c:Lcom/applovin/impl/z7$a;

.field public static final enum d:Lcom/applovin/impl/z7$a;

.field private static final synthetic e:[Lcom/applovin/impl/z7$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/z7$a;

    const-string v1, "UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z7$a;->a:Lcom/applovin/impl/z7$a;

    new-instance v0, Lcom/applovin/impl/z7$a;

    const-string v1, "STATIC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z7$a;->b:Lcom/applovin/impl/z7$a;

    new-instance v0, Lcom/applovin/impl/z7$a;

    const-string v1, "IFRAME"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z7$a;->c:Lcom/applovin/impl/z7$a;

    new-instance v0, Lcom/applovin/impl/z7$a;

    const-string v1, "HTML"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z7$a;->d:Lcom/applovin/impl/z7$a;

    invoke-static {}, Lcom/applovin/impl/z7$a;->a()[Lcom/applovin/impl/z7$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/z7$a;->e:[Lcom/applovin/impl/z7$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/z7$a;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/applovin/impl/z7$a;

    sget-object v1, Lcom/applovin/impl/z7$a;->a:Lcom/applovin/impl/z7$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/z7$a;->b:Lcom/applovin/impl/z7$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/z7$a;->c:Lcom/applovin/impl/z7$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/z7$a;->d:Lcom/applovin/impl/z7$a;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/z7$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/z7$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/z7$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/z7$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/z7$a;->e:[Lcom/applovin/impl/z7$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/z7$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/z7$a;

    return-object v0
.end method
