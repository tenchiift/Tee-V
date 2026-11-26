###### Class com.unity3d.ads.core.data.model.AdObjectState (com.unity3d.ads.core.data.model.AdObjectState)
.class public final enum Lcom/unity3d/ads/core/data/model/AdObjectState;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/unity3d/ads/core/data/model/AdObjectState;

.field public static final enum COMPLETED:Lcom/unity3d/ads/core/data/model/AdObjectState;

.field public static final enum EXPIRED:Lcom/unity3d/ads/core/data/model/AdObjectState;

.field public static final enum INIT:Lcom/unity3d/ads/core/data/model/AdObjectState;

.field public static final enum LOADED:Lcom/unity3d/ads/core/data/model/AdObjectState;

.field public static final enum SHOWING:Lcom/unity3d/ads/core/data/model/AdObjectState;


# direct methods
.method private static final synthetic $values()[Lcom/unity3d/ads/core/data/model/AdObjectState;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/unity3d/ads/core/data/model/AdObjectState;

    sget-object v1, Lcom/unity3d/ads/core/data/model/AdObjectState;->INIT:Lcom/unity3d/ads/core/data/model/AdObjectState;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/core/data/model/AdObjectState;->LOADED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/core/data/model/AdObjectState;->SHOWING:Lcom/unity3d/ads/core/data/model/AdObjectState;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/core/data/model/AdObjectState;->EXPIRED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/core/data/model/AdObjectState;->COMPLETED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    const-string v1, "INIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/unity3d/ads/core/data/model/AdObjectState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->INIT:Lcom/unity3d/ads/core/data/model/AdObjectState;

    new-instance v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    const-string v1, "LOADED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/unity3d/ads/core/data/model/AdObjectState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->LOADED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    new-instance v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    const-string v1, "SHOWING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/unity3d/ads/core/data/model/AdObjectState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->SHOWING:Lcom/unity3d/ads/core/data/model/AdObjectState;

    new-instance v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    const-string v1, "EXPIRED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/unity3d/ads/core/data/model/AdObjectState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->EXPIRED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    new-instance v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    const-string v1, "COMPLETED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/unity3d/ads/core/data/model/AdObjectState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->COMPLETED:Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-static {}, Lcom/unity3d/ads/core/data/model/AdObjectState;->$values()[Lcom/unity3d/ads/core/data/model/AdObjectState;

    move-result-object v0

    sput-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->$VALUES:[Lcom/unity3d/ads/core/data/model/AdObjectState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/unity3d/ads/core/data/model/AdObjectState;
    .registers 2

    const-class v0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unity3d/ads/core/data/model/AdObjectState;

    return-object p0
.end method

.method public static values()[Lcom/unity3d/ads/core/data/model/AdObjectState;
    .registers 1

    sget-object v0, Lcom/unity3d/ads/core/data/model/AdObjectState;->$VALUES:[Lcom/unity3d/ads/core/data/model/AdObjectState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unity3d/ads/core/data/model/AdObjectState;

    return-object v0
.end method
