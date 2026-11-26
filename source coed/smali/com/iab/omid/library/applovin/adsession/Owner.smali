###### Class com.iab.omid.library.applovin.adsession.Owner (com.iab.omid.library.applovin.adsession.Owner)
.class public final enum Lcom/iab/omid/library/applovin/adsession/Owner;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/iab/omid/library/applovin/adsession/Owner;

.field public static final enum JAVASCRIPT:Lcom/iab/omid/library/applovin/adsession/Owner;

.field public static final enum NATIVE:Lcom/iab/omid/library/applovin/adsession/Owner;

.field public static final enum NONE:Lcom/iab/omid/library/applovin/adsession/Owner;


# instance fields
.field private final owner:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/iab/omid/library/applovin/adsession/Owner;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/iab/omid/library/applovin/adsession/Owner;

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/Owner;->NATIVE:Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/Owner;->JAVASCRIPT:Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/Owner;->NONE:Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v1, 0x0

    const-string v2, "native"

    const-string v3, "NATIVE"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/Owner;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/Owner;->NATIVE:Lcom/iab/omid/library/applovin/adsession/Owner;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v1, 0x1

    const-string v2, "javascript"

    const-string v3, "JAVASCRIPT"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/Owner;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/Owner;->JAVASCRIPT:Lcom/iab/omid/library/applovin/adsession/Owner;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v1, 0x2

    const-string v2, "none"

    const-string v3, "NONE"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/Owner;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/Owner;->NONE:Lcom/iab/omid/library/applovin/adsession/Owner;

    invoke-static {}, Lcom/iab/omid/library/applovin/adsession/Owner;->$values()[Lcom/iab/omid/library/applovin/adsession/Owner;

    move-result-object v0

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/Owner;->$VALUES:[Lcom/iab/omid/library/applovin/adsession/Owner;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/iab/omid/library/applovin/adsession/Owner;->owner:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/iab/omid/library/applovin/adsession/Owner;
    .registers 2

    const-class v0, Lcom/iab/omid/library/applovin/adsession/Owner;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/iab/omid/library/applovin/adsession/Owner;

    return-object p0
.end method

.method public static values()[Lcom/iab/omid/library/applovin/adsession/Owner;
    .registers 1

    sget-object v0, Lcom/iab/omid/library/applovin/adsession/Owner;->$VALUES:[Lcom/iab/omid/library/applovin/adsession/Owner;

    invoke-virtual {v0}, [Lcom/iab/omid/library/applovin/adsession/Owner;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/iab/omid/library/applovin/adsession/Owner;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/iab/omid/library/applovin/adsession/Owner;->owner:Ljava/lang/String;

    return-object v0
.end method
