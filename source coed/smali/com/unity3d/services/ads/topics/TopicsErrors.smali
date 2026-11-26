###### Class com.unity3d.services.ads.topics.TopicsErrors (com.unity3d.services.ads.topics.TopicsErrors)
.class public final enum Lcom/unity3d/services/ads/topics/TopicsErrors;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/unity3d/services/ads/topics/TopicsErrors;

.field public static final enum ERROR_EXCEPTION:Lcom/unity3d/services/ads/topics/TopicsErrors;


# direct methods
.method private static final synthetic $values()[Lcom/unity3d/services/ads/topics/TopicsErrors;
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/unity3d/services/ads/topics/TopicsErrors;

    sget-object v1, Lcom/unity3d/services/ads/topics/TopicsErrors;->ERROR_EXCEPTION:Lcom/unity3d/services/ads/topics/TopicsErrors;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/unity3d/services/ads/topics/TopicsErrors;

    const-string v1, "ERROR_EXCEPTION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/unity3d/services/ads/topics/TopicsErrors;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/services/ads/topics/TopicsErrors;->ERROR_EXCEPTION:Lcom/unity3d/services/ads/topics/TopicsErrors;

    invoke-static {}, Lcom/unity3d/services/ads/topics/TopicsErrors;->$values()[Lcom/unity3d/services/ads/topics/TopicsErrors;

    move-result-object v0

    sput-object v0, Lcom/unity3d/services/ads/topics/TopicsErrors;->$VALUES:[Lcom/unity3d/services/ads/topics/TopicsErrors;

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

.method public static valueOf(Ljava/lang/String;)Lcom/unity3d/services/ads/topics/TopicsErrors;
    .registers 2

    const-class v0, Lcom/unity3d/services/ads/topics/TopicsErrors;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unity3d/services/ads/topics/TopicsErrors;

    return-object p0
.end method

.method public static values()[Lcom/unity3d/services/ads/topics/TopicsErrors;
    .registers 1

    sget-object v0, Lcom/unity3d/services/ads/topics/TopicsErrors;->$VALUES:[Lcom/unity3d/services/ads/topics/TopicsErrors;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unity3d/services/ads/topics/TopicsErrors;

    return-object v0
.end method
