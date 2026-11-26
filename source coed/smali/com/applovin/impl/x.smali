###### Class com.applovin.impl.x (com.applovin.impl.x)
.class public Lcom/applovin/impl/x;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Lcom/amazon/device/ads/DTBAdSize;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lcom/applovin/mediation/MaxAdFormat;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/x;->a:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/applovin/impl/x;->a(Lcom/applovin/mediation/MaxAdFormat;)Lcom/applovin/impl/x$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const-string v1, "type"

    invoke-static {p2, v1, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0, p2, p3, p1}, Lcom/applovin/impl/x;->a(ILcom/applovin/mediation/MaxAdFormat;Ljava/lang/String;)Lcom/amazon/device/ads/DTBAdSize;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/x;->b:Lcom/amazon/device/ads/DTBAdSize;

    return-void
.end method

.method private a(ILcom/applovin/mediation/MaxAdFormat;Ljava/lang/String;)Lcom/amazon/device/ads/DTBAdSize;
    .registers 5

    :try_start_0
    sget-object v0, Lcom/applovin/impl/x$a;->a:Lcom/applovin/impl/x$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne v0, p1, :cond_12

    new-instance p1, Lcom/amazon/device/ads/DTBAdSize$DTBVideo;

    const/16 p2, 0x140

    const/16 v0, 0x1e0

    invoke-direct {p1, p2, v0, p3}, Lcom/amazon/device/ads/DTBAdSize$DTBVideo;-><init>(IILjava/lang/String;)V

    return-object p1

    :cond_12
    sget-object v0, Lcom/applovin/impl/x$a;->b:Lcom/applovin/impl/x$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne v0, p1, :cond_30

    new-instance p1, Lcom/amazon/device/ads/DTBAdSize;

    invoke-virtual {p2}, Lcom/applovin/mediation/MaxAdFormat;->getSize()Lcom/applovin/sdk/AppLovinSdkUtils$Size;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdkUtils$Size;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Lcom/applovin/mediation/MaxAdFormat;->getSize()Lcom/applovin/sdk/AppLovinSdkUtils$Size;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/sdk/AppLovinSdkUtils$Size;->getHeight()I

    move-result p2

    invoke-direct {p1, v0, p2, p3}, Lcom/amazon/device/ads/DTBAdSize;-><init>(IILjava/lang/String;)V

    return-object p1

    :cond_30
    sget-object p2, Lcom/applovin/impl/x$a;->c:Lcom/applovin/impl/x$a;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-ne p2, p1, :cond_3e

    new-instance p1, Lcom/amazon/device/ads/DTBAdSize$DTBInterstitialAdSize;

    invoke-direct {p1, p3}, Lcom/amazon/device/ads/DTBAdSize$DTBInterstitialAdSize;-><init>(Ljava/lang/String;)V
    :try_end_3d
    .catchall {:try_start_0 .. :try_end_3d} :catchall_3e

    return-object p1

    :catchall_3e
    :cond_3e
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Lcom/applovin/mediation/MaxAdFormat;)Lcom/applovin/impl/x$a;
    .registers 2

    const/4 p1, 0x0

    if-eqz p1, :cond_6

    sget-object p1, Lcom/applovin/impl/x$a;->b:Lcom/applovin/impl/x$a;

    return-object p1

    :cond_6
    sget-object p1, Lcom/applovin/impl/x$a;->c:Lcom/applovin/impl/x$a;

    return-object p1
.end method


# virtual methods
.method public a()Lcom/amazon/device/ads/DTBAdSize;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/x;->b:Lcom/amazon/device/ads/DTBAdSize;

    return-object v0
.end method

###### Class com.applovin.impl.x.a (com.applovin.impl.x$a)
.class final enum Lcom/applovin/impl/x$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/x$a;

.field public static final enum b:Lcom/applovin/impl/x$a;

.field public static final enum c:Lcom/applovin/impl/x$a;

.field private static final synthetic d:[Lcom/applovin/impl/x$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/x$a;

    const-string v1, "VIDEO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/x$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/x$a;->a:Lcom/applovin/impl/x$a;

    new-instance v0, Lcom/applovin/impl/x$a;

    const-string v1, "DISPLAY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/x$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/x$a;->b:Lcom/applovin/impl/x$a;

    new-instance v0, Lcom/applovin/impl/x$a;

    const-string v1, "INTERSTITIAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/x$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/x$a;->c:Lcom/applovin/impl/x$a;

    invoke-static {}, Lcom/applovin/impl/x$a;->a()[Lcom/applovin/impl/x$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/x$a;->d:[Lcom/applovin/impl/x$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/x$a;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/impl/x$a;

    sget-object v1, Lcom/applovin/impl/x$a;->a:Lcom/applovin/impl/x$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/x$a;->b:Lcom/applovin/impl/x$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/x$a;->c:Lcom/applovin/impl/x$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/x$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/x$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/x$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/x$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/x$a;->d:[Lcom/applovin/impl/x$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/x$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/x$a;

    return-object v0
.end method
