###### Class com.iab.omid.library.applovin.adsession.media.PlayerState (com.iab.omid.library.applovin.adsession.media.PlayerState)
.class public final enum Lcom/iab/omid/library/applovin/adsession/media/PlayerState;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

.field public static final enum COLLAPSED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

.field public static final enum EXPANDED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

.field public static final enum FULLSCREEN:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

.field public static final enum MINIMIZED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

.field public static final enum NORMAL:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;


# instance fields
.field private final playerState:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->MINIMIZED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->COLLAPSED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->NORMAL:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->EXPANDED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->FULLSCREEN:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v1, 0x0

    const-string v2, "minimized"

    const-string v3, "MINIMIZED"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->MINIMIZED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v1, 0x1

    const-string v2, "collapsed"

    const-string v3, "COLLAPSED"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->COLLAPSED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v1, 0x2

    const-string v2, "normal"

    const-string v3, "NORMAL"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->NORMAL:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v1, 0x3

    const-string v2, "expanded"

    const-string v3, "EXPANDED"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->EXPANDED:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    new-instance v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    const/4 v1, 0x4

    const-string v2, "fullscreen"

    const-string v3, "FULLSCREEN"

    invoke-direct {v0, v3, v1, v2}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->FULLSCREEN:Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    invoke-static {}, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->$values()[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    move-result-object v0

    sput-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->$VALUES:[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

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

    iput-object p3, p0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->playerState:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/iab/omid/library/applovin/adsession/media/PlayerState;
    .registers 2

    const-class v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    return-object p0
.end method

.method public static values()[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;
    .registers 1

    sget-object v0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->$VALUES:[Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    invoke-virtual {v0}, [Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/iab/omid/library/applovin/adsession/media/PlayerState;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/iab/omid/library/applovin/adsession/media/PlayerState;->playerState:Ljava/lang/String;

    return-object v0
.end method
